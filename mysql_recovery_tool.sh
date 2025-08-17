#!/bin/bash

#################################################
# MySQL Binlog DELETE 到 INSERT 恢复脚本
# 
# 功能：将MySQL binlog中的DELETE语句转换为INSERT语句
# 作者：GitHub Copilot
# 版本：1.0
#################################################

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 显示帮助信息
show_help() {
    echo -e "${BLUE}MySQL Binlog 数据恢复工具${NC}"
    echo ""
    echo "用法: $0 [输入文件] [输出文件]"
    echo ""
    echo "参数:"
    echo "  输入文件    包含DELETE语句的binlog文件 (默认: delete-test.sql)"
    echo "  输出文件    生成的INSERT语句文件 (默认: restore.sql)"
    echo ""
    echo "示例:"
    echo "  $0 my_deletes.sql my_restore.sql"
    echo "  $0  # 使用默认文件名"
    echo ""
}

# 检查参数
if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    show_help
    exit 0
fi

# 设置文件名
input_file="${1:-delete-test.sql}"
output_file="${2:-restore.sql}"

# 检查输入文件
if [[ ! -f "$input_file" ]]; then
    echo -e "${RED}❌ 错误: 输入文件 '$input_file' 不存在${NC}"
    echo -e "${YELLOW}💡 请确保文件存在，或使用 -h 查看帮助${NC}"
    exit 1
fi

echo -e "${BLUE}🔄 开始转换...${NC}"
echo -e "📂 输入文件: $input_file"
echo -e "📂 输出文件: $output_file"
echo ""

# 执行转换
{
    echo "-- ================================================"
    echo "-- MySQL DELETE语句恢复为INSERT语句"
    echo "-- ================================================"
    echo "-- 原始文件: $input_file"
    echo "-- 生成时间: $(date '+%Y-%m-%d %H:%M:%S')"
    echo "-- 工具版本: MySQL Binlog Recovery Tool v1.0"
    echo "-- ================================================"
    echo ""
    echo "-- 开始数据恢复"
    echo ""
    
    # 转换逻辑
    awk '
    BEGIN {
        table_name = ""
        for (i = 1; i <= 50; i++) values[i] = ""  # 增大数组以适应更多字段
        max_param = 0
    }
    
    /^### DELETE FROM/ {
        # 输出之前的记录
        if (table_name != "" && max_param > 0) {
            printf "INSERT INTO %s VALUES (", table_name
            for (i = 1; i <= max_param; i++) {
                if (i > 1) printf ", "
                printf "%s", (values[i] != "" ? values[i] : "NULL")
            }
            printf ");\n\n"
        }
        
        # 提取新表名
        match($0, /DELETE FROM (.+)$/, arr)
        table_name = arr[1]
        
        # 重置数据
        for (i = 1; i <= 50; i++) values[i] = ""
        max_param = 0
        next
    }
    
    /^### WHERE/ { next }
    
    /^###   @[0-9]+=/ {
        # 提取参数和值
        match($0, /@([0-9]+)=([^\/]*) \/\*/, arr)
        param_num = int(arr[1])
        value_part = arr[2]
        
        # 去除空格
        gsub(/^[ \t]+|[ \t]+$/, "", value_part)
        
        # 处理值类型
        if (value_part == "NULL") {
            values[param_num] = "NULL"
        } else if (value_part ~ /^-?[0-9]+$/ || value_part ~ /^-?[0-9]*\.[0-9]+$/) {
            # 数字（整数或浮点数）
            values[param_num] = value_part
        } else if (value_part ~ /^'\''.*'\''$/) {
            # 已有引号
            values[param_num] = value_part
        } else {
            # 字符串，添加引号
            gsub(/'\''/, "'\'''\'''\''", value_part)
            values[param_num] = "'\''" value_part "'\''"
        }
        
        if (param_num > max_param) max_param = param_num
    }
    
    END {
        # 输出最后一条记录
        if (table_name != "" && max_param > 0) {
            printf "INSERT INTO %s VALUES (", table_name
            for (i = 1; i <= max_param; i++) {
                if (i > 1) printf ", "
                printf "%s", (values[i] != "" ? values[i] : "NULL")
            }
            printf ");\n"
        }
    }
    ' "$input_file"
    
    echo ""
    echo "-- ================================================"
    echo "-- 数据恢复完成"
    echo "-- ================================================"
    
} > "$output_file"

# 验证结果
if [[ -f "$output_file" ]]; then
    record_count=$(grep -c "INSERT INTO" "$output_file")
    
    echo -e "${GREEN}✅ 转换成功完成！${NC}"
    echo ""
    echo -e "${BLUE}📊 统计信息:${NC}"
    echo -e "   📁 输出文件: $output_file"
    echo -e "   📝 恢复记录数: $record_count 条"
    
    if [[ $record_count -gt 0 ]]; then
        field_count=$(grep "INSERT INTO" "$output_file" | head -1 | grep -o "," | wc -l)
        field_count=$((field_count + 1))
        echo -e "   🔢 每条记录字段数: $field_count 个"
    fi
    
    echo ""
    echo -e "${YELLOW}📋 使用方法:${NC}"
    echo -e "   1️⃣  查看结果: ${BLUE}cat $output_file${NC}"
    echo -e "   2️⃣  执行恢复: ${BLUE}mysql -u用户名 -p数据库名 < $output_file${NC}"
    echo ""
    echo -e "${RED}⚠️  重要提醒:${NC}"
    echo -e "   🔐 执行前请备份当前数据库"
    echo -e "   🔍 检查INSERT语句格式是否正确"
    echo -e "   🎯 确保目标表存在且结构匹配"
    echo -e "   🚫 注意可能的主键冲突问题"
    
else
    echo -e "${RED}❌ 转换失败！${NC}"
    exit 1
fi
