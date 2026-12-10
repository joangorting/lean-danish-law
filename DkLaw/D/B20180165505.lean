import DkLaw.Basic

namespace DkLaw.D.B20180165505
open DkLaw

def law : Law :=
  ⟨"B20180165505", "/eli/lta/2018/1655", "BEKH",
   "Bekendtgørelse om dyrlægers og apotekers opsplitning og udlevering af lægemidler til veterinær brug, og apotekers registrering til ordningen m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf))) "22" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "13", 0⟩, ⟨"§ 3, stk. 3", "20", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 21, stk. 3", "17", 0⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 22, stk. 4", "21", 0⟩, ⟨"§ 27, stk. 1", "3", 0⟩, ⟨"§ 27, stk. 1", "11", 0⟩, ⟨"§ 27, stk. 1", "13", 0⟩, ⟨"§ 27, stk. 1", "24", 0⟩, ⟨"§ 27, stk. 1", "25", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180165505
