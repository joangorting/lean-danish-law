import DkLaw.Basic

namespace DkLaw.D.B20250021105
open DkLaw

def law : Law :=
  ⟨"B20250021105", "/eli/lta/2025/211", "BEKH",
   "Bekendtgørelse om udgangstilladelse m.v. til personer, der er anbragt i hospital eller institution i Danmark i henhold til kriminalretlig afgørelse i medfør af kriminallov for Grønland og retsplejelov", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 6", "157", 1⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 14, stk. 2", "2", 0⟩, ⟨"§ 14, stk. 2", "3", 0⟩, ⟨"§ 14, stk. 2", "4", 0⟩, ⟨"§ 14, stk. 2", "7", 1⟩, ⟨"§ 14, stk. 2", "157", 1⟩, ⟨"§ 14, stk. 4", "157", 1⟩, ⟨"§ 14, stk. 5", "7", 1⟩, ⟨"§ 15", "3", 0⟩, ⟨"§ 15", "4", 0⟩, ⟨"§ 16, stk. 1", "6", 0⟩, ⟨"§ 16, stk. 2", "6", 0⟩, ⟨"§ 17", "8", 0⟩, ⟨"§ 18, stk. 1", "2", 0⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 1", "9", 3⟩, ⟨"§ 18, stk. 1", "10", 3⟩, ⟨"§ 18, stk. 1", "11", 0⟩, ⟨"§ 18, stk. 2", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6", "§ 157", "missing_para"⟩, ⟨"§ 14, stk. 2", "§ 157", "missing_para"⟩, ⟨"§ 14, stk. 4", "§ 157", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250021105
