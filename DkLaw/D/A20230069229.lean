import DkLaw.Basic

namespace DkLaw.D.A20230069229
open DkLaw

def law : Law :=
  ⟨"A20230069229", "/eli/lta/2023/692", "LBKH",
   "Bekendtgørelse af lov om miljømål m.v. for internationale naturbeskyttelsesområder (Miljømålsloven)", "Miljømålsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 7, []⟩ .leaf) "37" ⟨"active", 2, []⟩ (.node .leaf "37 a" ⟨"active", 1, []⟩ .leaf)) "38" ⟨"repealed", 0, []⟩ (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 2, []⟩ (.node .leaf "41" ⟨"active", 2, []⟩ .leaf))) "42" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "42 a" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 4, []⟩ .leaf) "44" ⟨"repealed", 0, []⟩ (.node .leaf "45" ⟨"active", 3, []⟩ .leaf)) "46" ⟨"active", 3, []⟩ (.node (.node .leaf "46 a" ⟨"active", 5, []⟩ .leaf) "46 b" ⟨"active", 3, []⟩ (.node .leaf "46 c" ⟨"active", 7, []⟩ .leaf)))) "46 d" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "46 e" ⟨"active", 2, []⟩ .leaf) "47" ⟨"active", 2, []⟩ .leaf) "48" ⟨"active", 1, []⟩ (.node .leaf "49" ⟨"repealed", 0, []⟩ .leaf)) "50" ⟨"active", 3, []⟩ (.node (.node .leaf "51" ⟨"repealed", 0, []⟩ .leaf) "52" ⟨"repealed", 0, []⟩ (.node .leaf "52 a" ⟨"active", 1, []⟩ .leaf))) "53" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "54" ⟨"repealed", 0, []⟩ .leaf) "55" ⟨"active", 2, []⟩ (.node .leaf "56" ⟨"active", 6, []⟩ .leaf)) "57" ⟨"active", 2, []⟩ (.node (.node .leaf "58" ⟨"active", 1, []⟩ .leaf) "59" ⟨"active", 1, []⟩ (.node .leaf "60" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 36, stk. 5", "36", 4⟩, ⟨"§ 37 a", "46 a", 0⟩, ⟨"§ 37 a", "46 e", 0⟩, ⟨"§ 39", "41", 0⟩, ⟨"§ 39", "42", 0⟩, ⟨"§ 40, stk. 2", "42 a", 0⟩, ⟨"§ 42", "40", 0⟩, ⟨"§ 43, stk. 1", "43", 4⟩, ⟨"§ 43, stk. 2", "40", 2⟩, ⟨"§ 43, stk. 3", "43", 1⟩, ⟨"§ 45, stk. 1", "43", 4⟩, ⟨"§ 45, stk. 2", "43", 1⟩, ⟨"§ 45, stk. 2", "43", 3⟩, ⟨"§ 45, stk. 2", "43", 4⟩, ⟨"§ 45, stk. 3", "43", 4⟩, ⟨"§ 46, stk. 2", "43", 0⟩, ⟨"§ 46, stk. 2", "45", 0⟩, ⟨"§ 46 a, stk. 3", "46 a", 1⟩, ⟨"§ 46 b, stk. 1", "45", 3⟩, ⟨"§ 46 b, stk. 1", "46", 2⟩, ⟨"§ 46 b, stk. 1", "46 b", 2⟩, ⟨"§ 46 b, stk. 2", "46 d", 1⟩, ⟨"§ 46 b, stk. 2", "46 e", 1⟩, ⟨"§ 46 b, stk. 3", "46", 2⟩, ⟨"§ 46 b, stk. 3", "46 d", 1⟩, ⟨"§ 46 b, stk. 3", "46 e", 1⟩, ⟨"§ 46 b, stk. 3", "46 c", 6⟩, ⟨"§ 46 c, stk. 2", "46 d", 1⟩, ⟨"§ 46 c, stk. 2", "46 e", 1⟩, ⟨"§ 46 c, stk. 2", "46 d", 0⟩, ⟨"§ 46 c, stk. 2", "46 e", 0⟩, ⟨"§ 46 c, stk. 3", "46 b", 0⟩, ⟨"§ 46 c, stk. 3", "46 d", 0⟩, ⟨"§ 46 c, stk. 3", "46 e", 0⟩, ⟨"§ 46 c, stk. 4", "46 b", 2⟩, ⟨"§ 46 c, stk. 5", "46 b", 3⟩, ⟨"§ 46 c, stk. 5", "46 d", 0⟩, ⟨"§ 46 c, stk. 5", "46 e", 0⟩, ⟨"§ 46 c, stk. 7", "46 c", 5⟩, ⟨"§ 46 c, stk. 7", "46 c", 6⟩, ⟨"§ 46 d, stk. 1", "46 b", 2⟩, ⟨"§ 46 d, stk. 2", "46 d", 1⟩, ⟨"§ 46 d, stk. 3", "46 a", 0⟩, ⟨"§ 46 d, stk. 3", "46 d", 1⟩, ⟨"§ 46 e, stk. 1", "46 b", 2⟩, ⟨"§ 50, stk. 2", "50", 1⟩, ⟨"§ 50, stk. 3", "50", 1⟩, ⟨"§ 55, stk. 2", "55", 1⟩, ⟨"§ 57, stk. 2", "46 c", 0⟩, ⟨"§ 57, stk. 2", "57", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230069229
