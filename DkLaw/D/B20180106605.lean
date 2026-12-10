import DkLaw.Basic

namespace DkLaw.D.B20180106605
open DkLaw

def law : Law :=
  ⟨"B20180106605", "/eli/lta/2018/1066", "BEKH",
   "Bekendtgørelse om bygge- og beskyttelseslinjer", "Byggelinjebekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 5", "16", 4⟩, ⟨"§ 5, stk. 5", "5", 0⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 3⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 2", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 5", "§ 16", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180106605
