import DkLaw.Basic

namespace DkLaw.D.B20060150605
open DkLaw

def law : Law :=
  ⟨"B20060150605", "/eli/lta/2006/1506", "BEKH",
   "Bekendtgørelse om udnævnelse og afskedigelse mv. af tjenestemænd ved institutioner under Kulturministeriet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060150605
