# تنظیمات latexmk برای متن کامل، کتاب‌های درسی و بخش‌ها
$pdf_mode = 4;

# نام زبان به نام PDF افزوده می‌شود: open-logic-complete-fa.pdf
$jobname = '%A-fa';

# واژه‌نامهٔ کتاب‌های درسی
add_cus_dep('glo','gls',0,'olgloss');
sub olgloss {
  my ($base)=@_;
  return system('makeindex','-s',"$base.ist",'-t',"$base.glg",'-o',"$base.gls","$base.glo");
}
