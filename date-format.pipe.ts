import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {

  transform(value: any, format: string = 'yyyy-MM-dd'): any {
    if (!value) {
      return '';
    }

    // 尝试将输入值转换为Date对象
    let date: Date;
    if (typeof value === 'string') {
      date = new Date(value);
    } else if (value instanceof Date) {
      date = value;
    } else {
      // 如果输入是时间戳
      date = new Date(value);
    }

    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 根据指定格式格式化日期
    switch (format) {
      case 'short':
        return this.formatDate(date, 'MM/dd/yyyy');
      case 'long':
        return this.formatDate(date, 'MMMM d, yyyy');
      case 'time':
        return this.formatDate(date, 'hh:mm a');
      case 'datetime':
        return this.formatDate(date, 'yyyy-MM-dd HH:mm:ss');
      default:
        return this.formatDate(date, format);
    }
  }

  private formatDate(date: Date, format: string): string {
    const year = date.getFullYear();
    const month = date.getMonth() + 1;
    const day = date.getDate();
    const hours = date.getHours();
    const minutes = date.getMinutes();
    const seconds = date.getSeconds();
    const milliseconds = date.getMilliseconds();

    // 替换格式字符串中的占位符
    return format
      .replace(/yyyy/g, year.toString())
      .replace(/MM/g, month.toString().padStart(2, '0'))
      .replace(/dd/g, day.toString().padStart(2, '0'))
      .replace(/HH/g, hours.toString().padStart(2, '0'))
      .replace(/mm/g, minutes.toString().padStart(2, '0'))
      .replace(/ss/g, seconds.toString().padStart(2, '0'))
      .replace(/d/g, day.toString())
      .replace(/M/g, month.toString())
      .replace(/h/g, (hours % 12 || 12).toString())
      .replace(/H/g, hours.toString())
      .replace(/m/g, minutes.toString())
      .replace(/s/g, seconds.toString())
      .replace(/a/g, hours >= 12 ? 'PM' : 'AM')
      .replace(/MMMM/g, this.getMonthName(month));
  }

  private getMonthName(month: number): string {
    const monthNames = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return monthNames[month - 1];
  }
}