import DkLaw.Basic

namespace DkLaw.D.B20180058905
open DkLaw

def law : Law :=
  ⟨"B20180058905", "/eli/lta/2018/589", "BEKH",
   "Bekendtgørelse om genopretningsplaner for pengeinstitutter og fondsmæglerselskaber I på Færøerne", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "5", 2⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 6", "5", 2⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 11, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 1", "2", 2⟩, ⟨"§ 11, stk. 1", "2", 3⟩, ⟨"§ 11, stk. 1", "2", 5⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "5", 1⟩, ⟨"§ 11, stk. 1", "5", 2⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 1", "10", 2⟩, ⟨"§ 11, stk. 1", "10", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180058905
