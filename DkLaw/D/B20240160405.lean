import DkLaw.Basic

namespace DkLaw.D.B20240160405
open DkLaw

def law : Law :=
  ⟨"B20240160405", "/eli/lta/2024/1604", "BEKH",
   "Bekendtgørelse om anmeldelse af det tekniske grundlag m.v. for livsforsikringsvirksomhed", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 9, []⟩ .leaf) "3" ⟨"active", 9, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 6", "3", 1⟩, ⟨"§ 2, stk. 7", "3", 2⟩, ⟨"§ 2, stk. 9", "5", 2⟩, ⟨"§ 2, stk. 9", "2", 8⟩, ⟨"§ 3, stk. 3", "29", 1⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 7", "3", 6⟩, ⟨"§ 3, stk. 8", "3", 6⟩, ⟨"§ 3, stk. 8", "3", 7⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 2", "2", 8⟩, ⟨"§ 4, stk. 3", "2", 8⟩, ⟨"§ 4, stk. 3", "5", 2⟩, ⟨"§ 4, stk. 3", "2", 9⟩, ⟨"§ 5, stk. 1", "2", 3⟩, ⟨"§ 6, stk. 1", "2", 7⟩, ⟨"§ 6, stk. 1", "3", 8⟩, ⟨"§ 6, stk. 1", "2", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "2", 8⟩, ⟨"§ 8, stk. 1", "2", 9⟩, ⟨"§ 8, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 3", "2", 8⟩, ⟨"§ 8, stk. 3", "2", 9⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 10, stk. 1", "9", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 3", "§ 29", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240160405
