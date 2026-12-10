import DkLaw.Basic

namespace DkLaw.D.B20220016105
open DkLaw

def law : Law :=
  ⟨"B20220016105", "/eli/lta/2022/161", "BEKH",
   "Bekendtgørelse om henlæggelse af visse beføjelser til Erhvervsstyrelsen efter lov om administration af tilskud fra Den Europæiske Regionalfond, Den Europæiske Socialfond Plus og Fonden for Retfærdig O", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220016105
