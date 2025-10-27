import { Pipe, PipeTransform } from '@angular/core';

/**
 * 自定义日期格式化管道
 * 将日期格式化为指定的格式
 */
@Pipe({
  name: 'dateFormatter'
})
export class DateFormatterPipe implements PipeTransform {
  transform(value: any, format: string = 'yyyy-MM-dd'): string {
    if (!value) {
      return '';
    }

    // 创建Date对象
    const date = new Date(value);
    
    // 检查是否为有效日期
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 根据格式参数格式化日期
    switch (format) {
      case 'short':
        return this.formatShortDate(date);
      case 'long':
        return this.formatLongDate(date);
      case 'time':
        return this.formatTime(date);
      case 'datetime':
        return this.formatDateTime(date);
      case 'dd/MM/yyyy':
        return this.formatDateWithSlashes(date);
      case 'MM-dd-yyyy':
        return this.formatDateWithDashes(date);
      default:
        return this.formatDefaultDate(date);
    }
  }

  private formatShortDate(date: Date): string {
    return date.toLocaleDateString();
  }

  private formatLongDate(date: Date): string {
    return date.toLocaleDateString('en-US', {
      weekday: 'long',
      year: 'numeric',
      month: 'long',
      day: 'numeric'
    });
  }

  private formatTime(date: Date): string {
    return date.toLocaleTimeString();
  }

  private formatDateTime(date: Date): string {
    return date.toLocaleString();
  }

  private formatDateWithSlashes(date: Date): string {
    const day = date.getDate().toString().padStart(2, '0');
    const month = (date.getMonth() + 1).toString().padStart(2, '0');
    const year = date.getFullYear();
    return `${day}/${month}/${year}`;
  }

  private formatDateWithDashes(date: Date): string {
    const day = date.getDate().toString().padStart(2, '0');
    const month = (date.getMonth() + 1).toString().padStart(2, '0');
    const year = date.getFullYear();
    return `${month}-${day}-${year}`;
  }

  private formatDefaultDate(date: Date): string {
    const year = date.getFullYear();
    const month = (date.getMonth() + 1).toString().padStart(2, '0');
    const day = date.getDate().toString().padStart(2, '0');
    return `${year}-${month}-${day}`;
  }
}