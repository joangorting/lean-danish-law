import DkLaw.Basic

namespace DkLaw.D.B20220074905
open DkLaw

def law : Law :=
  ⟨"B20220074905", "/eli/lta/2022/749", "BEKH",
   "Bekendtgørelse om binding af afsætningsbeløb i Grundejernes Investeringsfond, om indberetning af vedligeholdelsesregnskab og om administrationsgebyr", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "18 b", 1⟩, ⟨"§ 4, stk. 1", "18", 1⟩, ⟨"§ 4, stk. 1", "18 b", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "6", 1⟩, ⟨"§ 5, stk. 1", "6", 5⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 4", "9", 0⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "7", 2⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 9, stk. 1", "8", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10", "8", 2⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 12", "7", 0⟩, ⟨"§ 17, stk. 2", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 18 b", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 18", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 18 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220074905
