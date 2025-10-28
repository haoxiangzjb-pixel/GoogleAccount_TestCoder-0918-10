import { Component } from '@angular/core';
import { DateFormatPipe } from './date-format.pipe';

@Component({
  selector: 'app-root',
  template: `
    <h1>日期格式化管道示例</h1>
    <div>
      <p>原始日期: {{ currentDate }}</p>
      <p>默认格式 (yyyy-MM-dd): {{ currentDate | dateFormat }}</p>
      <p>短格式: {{ currentDate | dateFormat:'short' }}</p>
      <p>长格式: {{ currentDate | dateFormat:'long' }}</p>
      <p>时间格式: {{ currentDate | dateFormat:'time' }}</p>
      <p>日期时间格式: {{ currentDate | dateFormat:'datetime' }}</p>
      <p>自定义格式 (MM/dd/yyyy): {{ currentDate | dateFormat:'MM/dd/yyyy' }}</p>
      <p>自定义格式 (dd-MM-yyyy HH:mm): {{ currentDate | dateFormat:'dd-MM-yyyy HH:mm' }}</p>
      <p>自定义格式 (yyyy年MM月dd日): {{ currentDate | dateFormat:'yyyy年MM月dd日' }}</p>
    </div>
  `,
  standalone: true,
  imports: [DateFormatPipe]
})
export class AppComponent {
  currentDate: Date = new Date();
}