import DkLaw.Basic

namespace DkLaw.D.B20200025705
open DkLaw

def law : Law :=
  ⟨"B20200025705", "/eli/lta/2020/257", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af gennemførelsesforordning om angivelse af oprindelsesland eller herkomststed for den primære ingrediens i en fødevare", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200025705
