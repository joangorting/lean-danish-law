import DkLaw.Basic

namespace DkLaw.D.B19800035205
open DkLaw

def law : Law :=
  ⟨"B19800035205", "/eli/lta/1980/352", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende de fysiurgiske hospitaler i Hornbæk og Hald fra socialministeriet til henholdsvis undervisningsministeriet og indenrig", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19800035205
