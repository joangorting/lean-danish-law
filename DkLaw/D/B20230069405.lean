import DkLaw.Basic

namespace DkLaw.D.B20230069405
open DkLaw

def law : Law :=
  ⟨"B20230069405", "/eli/lta/2023/694", "BEKH",
   "Bekendtgørelse om erstatning og udgifter ved bekæmpelse og forebyggelse af husdyrsygdomme m.v.", "Erstatningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 6", "3", 1⟩, ⟨"§ 3, stk. 6", "3", 2⟩, ⟨"§ 3, stk. 6", "3", 3⟩, ⟨"§ 3, stk. 6", "3", 4⟩, ⟨"§ 3, stk. 6", "3", 5⟩, ⟨"§ 4, stk. 2", "4", 3⟩, ⟨"§ 4, stk. 3", "11", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 3", "6", 0⟩, ⟨"§ 13, stk. 1", "1", 2⟩, ⟨"§ 13, stk. 2", "1", 1⟩, ⟨"§ 13, stk. 2", "1", 2⟩, ⟨"§ 13, stk. 2", "1", 3⟩, ⟨"§ 14, stk. 1", "13", 1⟩, ⟨"§ 14, stk. 1", "13", 2⟩, ⟨"§ 14, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "13", 2⟩, ⟨"§ 14, stk. 3", "13", 1⟩, ⟨"§ 15, stk. 1", "1", 2⟩, ⟨"§ 16, stk. 1", "1", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 3", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230069405
