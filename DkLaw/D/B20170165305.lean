import DkLaw.Basic

namespace DkLaw.D.B20170165305
open DkLaw

def law : Law :=
  ⟨"B20170165305", "/eli/lta/2017/1653", "BEKH",
   "Bekendtgørelse om valg og certificering af tilsynsførende ved frie grundskoler m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 4, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 8, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "12", 0⟩, ⟨"§ 6, stk. 1", "15", 0⟩, ⟨"§ 6, stk. 1", "8", 0⟩, ⟨"§ 6, stk. 2", "12", 0⟩, ⟨"§ 6, stk. 2", "15", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "12", 0⟩, ⟨"§ 8, stk. 1", "15", 0⟩, ⟨"§ 8, stk. 2", "13", 0⟩, ⟨"§ 8, stk. 2", "14", 0⟩, ⟨"§ 8, stk. 2", "15", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 1", "16", 0⟩, ⟨"§ 11", "12", 0⟩, ⟨"§ 11", "15", 0⟩, ⟨"§ 16", "14", 0⟩, ⟨"§ 19, stk. 1", "22", 0⟩, ⟨"§ 19, stk. 1", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170165305
