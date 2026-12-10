import DkLaw.Basic

namespace DkLaw.D.B20130112105
open DkLaw

def law : Law :=
  ⟨"B20130112105", "/eli/lta/2013/1121", "BEKH",
   "Bekendtgørelse om forretningsorden for Ankenævnet for Søfartsforhold", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 6", "2", 1⟩, ⟨"§ 4, stk. 4", "2", 4⟩, ⟨"§ 4, stk. 4", "2", 2⟩, ⟨"§ 4, stk. 4", "2", 3⟩, ⟨"§ 9, stk. 2", "7", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130112105
