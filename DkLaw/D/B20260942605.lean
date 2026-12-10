import DkLaw.Basic

namespace DkLaw.D.B20260942605
open DkLaw

def law : Law :=
  ⟨"B20260942605", "/eli/retsinfo/2026/9426", "BEKH",
   "Straksregulering nr. 19 - 2026 Om stop for fiskeri af brisling i Østersøen ICES-område 3bcd", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260942605
