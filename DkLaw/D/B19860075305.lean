import DkLaw.Basic

namespace DkLaw.D.B19860075305
open DkLaw

def law : Law :=
  ⟨"B19860075305", "/eli/lta/1986/753", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Boligsparekontrakter fra Finansministeriet til Boligministeriet)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19860075305
