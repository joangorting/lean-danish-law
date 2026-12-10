import DkLaw.Basic

namespace DkLaw.D.B20190090805
open DkLaw

def law : Law :=
  ⟨"B20190090805", "/eli/lta/2019/908", "BEKH",
   "Bekendtgørelse om miljøkrav i forbindelse med etablering og drift af autoværksteder m.v.", "Autoværkstedsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 7, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "12", 1⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "14", 0⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 5, stk. 2", "13", 0⟩, ⟨"§ 6", "9", 0⟩, ⟨"§ 6", "11", 0⟩, ⟨"§ 6", "14", 0⟩, ⟨"§ 7, stk. 1", "21", 0⟩, ⟨"§ 7, stk. 2", "10", 6⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 9, stk. 4", "5 u", 1⟩, ⟨"§ 9, stk. 5", "8", 0⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 10, stk. 6", "10", 6⟩, ⟨"§ 10, stk. 7", "10", 6⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "16", 1⟩, ⟨"§ 15, stk. 1", "16", 3⟩, ⟨"§ 15, stk. 1", "19", 0⟩, ⟨"§ 15, stk. 1", "22", 0⟩, ⟨"§ 15, stk. 2", "7", 0⟩, ⟨"§ 15, stk. 2", "13", 0⟩, ⟨"§ 15, stk. 2", "7", 2⟩, ⟨"§ 15, stk. 2", "10", 6⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 2", "7", 0⟩, ⟨"§ 16, stk. 2", "13", 0⟩, ⟨"§ 16, stk. 2", "19", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 19", "5", 2⟩, ⟨"§ 19", "7", 0⟩, ⟨"§ 19", "13", 0⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 1", "13", 0⟩, ⟨"§ 20, stk. 2", "7", 0⟩, ⟨"§ 20, stk. 2", "13", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21", "6", 0⟩, ⟨"§ 21", "14", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 21", "7", 0⟩, ⟨"§ 22, stk. 2", "19", 0⟩, ⟨"§ 22, stk. 2", "20", 2⟩, ⟨"§ 22, stk. 2", "21", 0⟩, ⟨"§ 23, stk. 1", "5", 0⟩, ⟨"§ 23, stk. 1", "7", 0⟩, ⟨"§ 23, stk. 1", "9", 0⟩, ⟨"§ 23, stk. 1", "10", 0⟩, ⟨"§ 23, stk. 1", "11", 0⟩, ⟨"§ 23, stk. 1", "12", 0⟩, ⟨"§ 23, stk. 1", "13", 1⟩, ⟨"§ 23, stk. 1", "21", 0⟩, ⟨"§ 23, stk. 1", "7", 2⟩, ⟨"§ 23, stk. 1", "10", 6⟩, ⟨"§ 23, stk. 1", "14", 0⟩, ⟨"§ 23, stk. 1", "17", 0⟩, ⟨"§ 23, stk. 1", "16", 1⟩, ⟨"§ 23, stk. 1", "16", 2⟩, ⟨"§ 23, stk. 1", "16", 3⟩, ⟨"§ 23, stk. 1", "19", 0⟩, ⟨"§ 23, stk. 1", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 4", "§ 5 u", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190090805
