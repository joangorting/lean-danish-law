import DkLaw.Basic

namespace DkLaw.D.B20220113505
open DkLaw

def law : Law :=
  ⟨"B20220113505", "/eli/lta/2022/1135", "BEKH",
   "Bekendtgørelse om gødning og jordforbedringsmidler m.v.", "Gødningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 8, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "8", 0⟩, ⟨"§ 3, stk. 3", "17", 0⟩, ⟨"§ 3, stk. 3", "19", 1⟩, ⟨"§ 5, stk. 2", "9", 2⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 12", "1", 0⟩, ⟨"§ 15, stk. 1", "17", 0⟩, ⟨"§ 15, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 1", "5", 0⟩, ⟨"§ 19, stk. 2", "5", 0⟩, ⟨"§ 21", "5", 0⟩, ⟨"§ 21", "6", 0⟩, ⟨"§ 22", "3", 0⟩, ⟨"§ 24, stk. 1", "3", 1⟩, ⟨"§ 24, stk. 1", "3", 2⟩, ⟨"§ 24, stk. 1", "5", 0⟩, ⟨"§ 24, stk. 1", "10", 0⟩, ⟨"§ 24, stk. 1", "13", 0⟩, ⟨"§ 24, stk. 1", "15", 0⟩, ⟨"§ 24, stk. 1", "19", 0⟩, ⟨"§ 25, stk. 3", "6", 0⟩, ⟨"§ 25, stk. 3", "3", 1⟩, ⟨"§ 25, stk. 3", "3", 2⟩, ⟨"§ 25, stk. 7", "6", 5⟩, ⟨"§ 25, stk. 7", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220113505
