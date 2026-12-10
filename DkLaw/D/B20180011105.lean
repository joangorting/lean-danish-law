import DkLaw.Basic

namespace DkLaw.D.B20180011105
open DkLaw

def law : Law :=
  ⟨"B20180011105", "/eli/lta/2018/111", "BEKH",
   "Bekendtgørelse om Grønlands inddeling i retskredse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180011105
