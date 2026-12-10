import DkLaw.Basic

namespace DkLaw.D.A20240040029
open DkLaw

def law : Law :=
  ⟨"A20240040029", "/eli/lta/2024/400", "LBKH",
   "Bekendtgørelse af lov om udlejning af fast ejendom til ferie- og fritidsformål m.v. og campering m.v.", "Sommerhusloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "10 a" ⟨"active", 9, []⟩ (.node (.node .leaf "10 b" ⟨"active", 3, []⟩ .leaf) "10 c" ⟨"active", 3, []⟩ .leaf)) "10 d" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "10 e" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ .leaf) "11 a" ⟨"repealed", 0, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf))) "13" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "3 a" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"repealed", 0, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "2", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3 a", "3", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 2", "10 a", 1⟩, ⟨"§ 10, stk. 2", "10 a", 2⟩, ⟨"§ 10 a, stk. 2", "4", 0⟩, ⟨"§ 10 a, stk. 2", "2", 2⟩, ⟨"§ 10 a, stk. 2", "2", 3⟩, ⟨"§ 10 a, stk. 2", "3", 0⟩, ⟨"§ 10 a, stk. 2", "3 a", 0⟩, ⟨"§ 10 a, stk. 2", "1", 1⟩, ⟨"§ 10 a, stk. 2", "5", 0⟩, ⟨"§ 10 a, stk. 2", "6", 1⟩, ⟨"§ 10 a, stk. 3", "10 a", 1⟩, ⟨"§ 10 a, stk. 4", "5", 0⟩, ⟨"§ 10 a, stk. 4", "6", 1⟩, ⟨"§ 10 a, stk. 5", "5", 0⟩, ⟨"§ 10 a, stk. 5", "6", 1⟩, ⟨"§ 10 a, stk. 6", "5", 0⟩, ⟨"§ 10 a, stk. 6", "6", 1⟩, ⟨"§ 10 a, stk. 7", "10 a", 1⟩, ⟨"§ 10 a, stk. 7", "10 a", 2⟩, ⟨"§ 10 a, stk. 8", "10 a", 1⟩, ⟨"§ 10 a, stk. 8", "10 a", 2⟩, ⟨"§ 10 b, stk. 1", "1", 0⟩, ⟨"§ 10 b, stk. 1", "4", 0⟩, ⟨"§ 10 b, stk. 1", "5", 0⟩, ⟨"§ 10 b, stk. 1", "6", 1⟩, ⟨"§ 10 b, stk. 1", "2", 0⟩, ⟨"§ 10 b, stk. 1", "10", 3⟩, ⟨"§ 10 b, stk. 2", "2", 3⟩, ⟨"§ 10 b, stk. 2", "3", 0⟩, ⟨"§ 10 b, stk. 2", "3 a", 0⟩, ⟨"§ 10 c, stk. 1", "5", 0⟩, ⟨"§ 10 c, stk. 1", "6", 1⟩, ⟨"§ 10 c, stk. 2", "10 c", 1⟩, ⟨"§ 10 d, stk. 2", "10 d", 1⟩, ⟨"§ 10 d, stk. 3", "10 d", 1⟩, ⟨"§ 10 e, stk. 1", "2", 0⟩, ⟨"§ 10 e, stk. 1", "8", 0⟩, ⟨"§ 10 e, stk. 1", "3", 0⟩, ⟨"§ 10 e, stk. 1", "2", 2⟩, ⟨"§ 10 e, stk. 1", "3 a", 0⟩, ⟨"§ 10 e, stk. 3", "10 e", 1⟩, ⟨"§ 10 e, stk. 4", "2", 0⟩, ⟨"§ 10 e, stk. 4", "8", 0⟩, ⟨"§ 10 e, stk. 4", "3", 0⟩, ⟨"§ 10 e, stk. 4", "2", 2⟩, ⟨"§ 10 e, stk. 4", "10 e", 1⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 2", "8", 0⟩, ⟨"§ 12, stk. 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240040029
