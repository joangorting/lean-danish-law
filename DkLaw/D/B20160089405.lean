import DkLaw.Basic

namespace DkLaw.D.B20160089405
open DkLaw

def law : Law :=
  ⟨"B20160089405", "/eli/lta/2016/894", "BEKH",
   "Bekendtgørelse om vurdering og risikostyring for oversvømmelser fra havet, fjorde eller andre dele af søterritoriet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 7, stk. 1", "8", 2⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10", "2", 2⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 6", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160089405
