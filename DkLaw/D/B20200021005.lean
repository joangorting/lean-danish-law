import DkLaw.Basic

namespace DkLaw.D.B20200021005
open DkLaw

def law : Law :=
  ⟨"B20200021005", "/eli/lta/2020/210", "BEKH",
   "Bekendtgørelse om kvælstofprognosen for planperioden 2019/2020", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200021005
