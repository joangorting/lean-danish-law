import DkLaw.Basic

namespace DkLaw.D.B20050013505
open DkLaw

def law : Law :=
  ⟨"B20050013505", "/eli/lta/2005/135", "BEKH",
   "Bekendtgørelse om forbud mod sejlads, ankring og fiskeri mv. i visse områder i danske farvande", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 8, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 5, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 16, stk. 5", "16", 2⟩, ⟨"§ 16, stk. 6", "16", 3⟩, ⟨"§ 16, stk. 7", "16", 2⟩, ⟨"§ 16, stk. 8", "16", 4⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 4", "19", 2⟩, ⟨"§ 19, stk. 5", "19", 3⟩, ⟨"§ 19, stk. 5", "19", 4⟩, ⟨"§ 20, stk. 2", "20", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050013505
