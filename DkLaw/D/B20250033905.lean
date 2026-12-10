import DkLaw.Basic

namespace DkLaw.D.B20250033905
open DkLaw

def law : Law :=
  ⟨"B20250033905", "/eli/lta/2025/339", "BEKH",
   "Bekendtgørelse om ansøgningspuljen til civilsamfundsindsats til tidligere anbragte unge på § 110-boformer", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 8, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 4, []⟩ (.node .leaf "27" ⟨"active", 2, []⟩ .leaf)))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 2, []⟩ (.node .leaf "31" ⟨"active", 3, []⟩ .leaf)) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 1, []⟩ (.node .leaf "36" ⟨"active", 1, []⟩ .leaf))) "37" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "40" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "110", 0⟩, ⟨"§ 1", "15", 0⟩, ⟨"§ 2", "110", 0⟩, ⟨"§ 3, stk. 2", "110", 0⟩, ⟨"§ 6", "110", 0⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 17, stk. 2", "38", 0⟩, ⟨"§ 17, stk. 2", "37", 1⟩, ⟨"§ 25, stk. 3", "25", 1⟩, ⟨"§ 29, stk. 1", "21", 0⟩, ⟨"§ 29, stk. 1", "22", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 35", "37", 0⟩, ⟨"§ 35", "39", 0⟩, ⟨"§ 38", "37", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 110", "missing_para"⟩, ⟨"§ 2", "§ 110", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 110", "missing_para"⟩, ⟨"§ 6", "§ 110", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250033905
