import DkLaw.Basic

namespace DkLaw.D.B19470002005
open DkLaw

def law : Law :=
  ⟨"B19470002005", "/eli/lta/1947/20", "BEKH",
   "Bekendtgørelse vedrørende Fredning af stenene i Røddinge Bugt ved Møn.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19470002005
