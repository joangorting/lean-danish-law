import DkLaw.Basic

namespace DkLaw.D.B20200202605
open DkLaw

def law : Law :=
  ⟨"B20200202605", "/eli/lta/2020/2026", "BEKH",
   "Bekendtgørelse for Færøerne om personer, der tages i forvaring efter retsplejeloven", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "5", 0⟩, ⟨"§ 2", "9", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "1", 1⟩, ⟨"§ 4", "3", 2⟩, ⟨"§ 4", "20", 2⟩, ⟨"§ 4", "20", 3⟩, ⟨"§ 4", "21", 2⟩, ⟨"§ 4", "22", 0⟩, ⟨"§ 4", "24", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 2", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 3, stk. 2", "stk_out_of_range"⟩, ⟨"§ 4", "§ 20", "missing_para"⟩, ⟨"§ 4", "§ 20", "missing_para"⟩, ⟨"§ 4", "§ 21", "missing_para"⟩, ⟨"§ 4", "§ 22", "missing_para"⟩, ⟨"§ 4", "§ 24", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200202605
