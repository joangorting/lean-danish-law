import DkLaw.Basic

namespace DkLaw.D.B20110110605
open DkLaw

def law : Law :=
  ⟨"B20110110605", "/eli/lta/2011/1106", "BEKH",
   "Bekendtgørelse om satser pr. 1. januar 2012 i henhold til lov om arbejdsskadesikring i Grønland", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "29", 1⟩, ⟨"§ 1", "29", 2⟩, ⟨"§ 6, stk. 3", "32", 2⟩, ⟨"§ 6, stk. 4", "38", 3⟩, ⟨"§ 6, stk. 4", "38", 4⟩, ⟨"§ 6, stk. 5", "40", 1⟩, ⟨"§ 7, stk. 3", "27", 2⟩, ⟨"§ 7, stk. 4", "34", 3⟩, ⟨"§ 7, stk. 5", "36", 1⟩, ⟨"§ 9, stk. 3", "55", 0⟩, ⟨"§ 9, stk. 3", "59", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 29", "missing_para"⟩, ⟨"§ 1", "§ 29", "missing_para"⟩, ⟨"§ 6, stk. 3", "§ 32", "missing_para"⟩, ⟨"§ 6, stk. 4", "§ 38", "missing_para"⟩, ⟨"§ 6, stk. 4", "§ 38", "missing_para"⟩, ⟨"§ 6, stk. 5", "§ 40", "missing_para"⟩, ⟨"§ 7, stk. 3", "§ 27", "missing_para"⟩, ⟨"§ 7, stk. 4", "§ 34", "missing_para"⟩, ⟨"§ 7, stk. 5", "§ 36", "missing_para"⟩, ⟨"§ 9, stk. 3", "§ 55", "missing_para"⟩, ⟨"§ 9, stk. 3", "§ 59", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110110605
