import DkLaw.Basic

namespace DkLaw.D.B20140058705
open DkLaw

def law : Law :=
  ⟨"B20140058705", "/eli/lta/2014/587", "BEKH",
   "Bekendtgørelse for Færøerne om autoriserede sundhedspersoners patientjournaler", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 8, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 3", "4", 1⟩, ⟨"§ 9, stk. 4", "4", 4⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 12, stk. 4", "9", 2⟩, ⟨"§ 12, stk. 4", "9", 4⟩, ⟨"§ 14, stk. 6", "14", 2⟩, ⟨"§ 14, stk. 6", "14", 1⟩, ⟨"§ 14, stk. 7", "15", 2⟩, ⟨"§ 16, stk. 2", "19", 0⟩, ⟨"§ 16, stk. 2", "23", 0⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 21, stk. 1", "14", 1⟩, ⟨"§ 21, stk. 1", "14", 2⟩, ⟨"§ 21, stk. 1", "14", 3⟩, ⟨"§ 21, stk. 1", "14", 4⟩, ⟨"§ 21, stk. 1", "14", 5⟩, ⟨"§ 21, stk. 1", "14", 6⟩, ⟨"§ 21, stk. 1", "14", 7⟩, ⟨"§ 21, stk. 3", "14", 1⟩, ⟨"§ 21, stk. 3", "14", 2⟩, ⟨"§ 21, stk. 3", "14", 3⟩, ⟨"§ 21, stk. 3", "14", 4⟩, ⟨"§ 21, stk. 3", "14", 5⟩, ⟨"§ 21, stk. 3", "14", 6⟩, ⟨"§ 21, stk. 3", "14", 7⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 25, stk. 1", "3", 1⟩, ⟨"§ 25, stk. 1", "3", 4⟩, ⟨"§ 25, stk. 1", "5", 0⟩, ⟨"§ 25, stk. 1", "6", 0⟩, ⟨"§ 25, stk. 1", "7", 2⟩, ⟨"§ 25, stk. 1", "7", 3⟩, ⟨"§ 25, stk. 1", "9", 0⟩, ⟨"§ 25, stk. 1", "17", 0⟩, ⟨"§ 25, stk. 1", "21", 0⟩, ⟨"§ 25, stk. 1", "23", 0⟩, ⟨"§ 25, stk. 1", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140058705
