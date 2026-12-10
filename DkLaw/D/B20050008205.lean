import DkLaw.Basic

namespace DkLaw.D.B20050008205
open DkLaw

def law : Law :=
  ⟨"B20050008205", "/eli/lta/2005/82", "BEKH",
   "Bekendtgørelse om fastlæggelse af rammerne for anvendelse og indbyrdes prioritering af de samlede radiofrekvensressourcer i Grønland (frekvensplan)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050008205
