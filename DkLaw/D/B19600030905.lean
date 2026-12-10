import DkLaw.Basic

namespace DkLaw.D.B19600030905
open DkLaw

def law : Law :=
  ⟨"B19600030905", "/eli/lta/1960/309", "BEKH",
   "Bekendtgørelse om forsvarets, civilforsvarets og brandvæsernes køretøjer. (* 1)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 7, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "8", 1⟩, ⟨"§ 2, stk. 2", "20", 4⟩, ⟨"§ 2, stk. 2", "22", 1⟩, ⟨"§ 2, stk. 3", "23", 3⟩, ⟨"§ 2, stk. 4", "25", 1⟩, ⟨"§ 2, stk. 5", "25", 3⟩, ⟨"§ 2, stk. 6", "27", 0⟩, ⟨"§ 2, stk. 7", "49", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 3", "2", 2⟩, ⟨"§ 3", "2", 3⟩, ⟨"§ 3", "2", 4⟩, ⟨"§ 3", "2", 6⟩, ⟨"§ 4, stk. 2", "18", 0⟩, ⟨"§ 4, stk. 2", "17", 2⟩, ⟨"§ 4, stk. 3", "49", 4⟩, ⟨"§ 8, stk. 1", "25", 1⟩, ⟨"§ 8, stk. 2", "25", 3⟩, ⟨"§ 8, stk. 3", "25", 4⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 20", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 22", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 23", "missing_para"⟩, ⟨"§ 2, stk. 4", "§ 25", "missing_para"⟩, ⟨"§ 2, stk. 5", "§ 25", "missing_para"⟩, ⟨"§ 2, stk. 6", "§ 27", "missing_para"⟩, ⟨"§ 2, stk. 7", "§ 49", "missing_para"⟩, ⟨"§ 4, stk. 2", "§ 18", "missing_para"⟩, ⟨"§ 4, stk. 2", "§ 17", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 49", "missing_para"⟩, ⟨"§ 8, stk. 1", "§ 25", "missing_para"⟩, ⟨"§ 8, stk. 2", "§ 25", "missing_para"⟩, ⟨"§ 8, stk. 3", "§ 25", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19600030905
