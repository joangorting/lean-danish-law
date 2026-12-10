import DkLaw.Basic

namespace DkLaw.D.B20210255605
open DkLaw

def law : Law :=
  ⟨"B20210255605", "/eli/lta/2021/2556", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod at lande med passagerer fra visse lande og regioner uden negativ covid-19-test", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210255605
