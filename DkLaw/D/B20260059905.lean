import DkLaw.Basic

namespace DkLaw.D.B20260059905
open DkLaw

def law : Law :=
  ⟨"B20260059905", "/eli/lta/2026/599", "BEKH",
   "Bekendtgørelse om arbejdsrelateret vold uden for arbejdstid", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9", "65 a", 0⟩, ⟨"§ 9", "65 d", 0⟩, ⟨"§ 9", "65 b", 0⟩, ⟨"§ 11", "81", 1⟩, ⟨"§ 11", "81", 2⟩, ⟨"§ 11", "81", 3⟩, ⟨"§ 11", "81", 4⟩, ⟨"§ 11", "81", 5⟩, ⟨"§ 12", "81 c", 0⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 2", "82", 3⟩, ⟨"§ 14, stk. 2", "82", 4⟩, ⟨"§ 14, stk. 2", "82", 5⟩, ⟨"§ 14, stk. 2", "82", 6⟩, ⟨"§ 14, stk. 2", "82", 7⟩, ⟨"§ 14, stk. 2", "82", 8⟩, ⟨"§ 14, stk. 2", "82 a", 0⟩, ⟨"§ 14, stk. 2", "87", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9", "§ 65 a", "missing_para"⟩, ⟨"§ 9", "§ 65 d", "missing_para"⟩, ⟨"§ 9", "§ 65 b", "missing_para"⟩, ⟨"§ 11", "§ 81", "missing_para"⟩, ⟨"§ 11", "§ 81", "missing_para"⟩, ⟨"§ 11", "§ 81", "missing_para"⟩, ⟨"§ 11", "§ 81", "missing_para"⟩, ⟨"§ 11", "§ 81", "missing_para"⟩, ⟨"§ 12", "§ 81 c", "missing_para"⟩, ⟨"§ 14, stk. 2", "§ 82", "missing_para"⟩, ⟨"§ 14, stk. 2", "§ 82", "missing_para"⟩, ⟨"§ 14, stk. 2", "§ 82", "missing_para"⟩, ⟨"§ 14, stk. 2", "§ 82", "missing_para"⟩, ⟨"§ 14, stk. 2", "§ 82", "missing_para"⟩, ⟨"§ 14, stk. 2", "§ 82", "missing_para"⟩, ⟨"§ 14, stk. 2", "§ 82 a", "missing_para"⟩, ⟨"§ 14, stk. 2", "§ 87", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260059905
