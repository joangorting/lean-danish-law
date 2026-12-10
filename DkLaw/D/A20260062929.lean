import DkLaw.Basic

namespace DkLaw.D.A20260062929
open DkLaw

def law : Law :=
  ⟨"A20260062929", "/eli/lta/2026/629", "LBKH",
   "Bekendtgørelse af lov om almen voksenuddannelse og om anerkendelse af realkompetence i forhold til fag i almen voksenuddannelse, i uddannelsen til hf-eksamen og i uddannelsen til almen studentereksame", "Avu-loven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "12 a" ⟨"active", 4, []⟩ .leaf)) "12 b" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf) "14 a" ⟨"active", 1, []⟩ (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "22 a" ⟨"active", 2, []⟩ .leaf) "22 b" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf)))) "25 a" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 5, []⟩ .leaf) "32" ⟨"active", 4, []⟩ .leaf) "33" ⟨"active", 2, []⟩ (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"repealed", 0, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "7 a" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "5", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7 a", "2", 2⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12 a, stk. 2", "12 a", 1⟩, ⟨"§ 12 b, stk. 1", "12 a", 1⟩, ⟨"§ 12 b, stk. 2", "12 a", 1⟩, ⟨"§ 12 b, stk. 3", "12 b", 1⟩, ⟨"§ 12 b, stk. 3", "12 b", 2⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 16", "5", 1⟩, ⟨"§ 16", "6", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 22 a, stk. 2", "22 a", 1⟩, ⟨"§ 22 b, stk. 1", "2", 5⟩, ⟨"§ 22 b, stk. 1", "14 a", 0⟩, ⟨"§ 22 b, stk. 2", "22 b", 1⟩, ⟨"§ 23, stk. 2", "3", 2⟩, ⟨"§ 24, stk. 1", "31", 0⟩, ⟨"§ 24, stk. 2", "31", 0⟩, ⟨"§ 24, stk. 2", "17", 0⟩, ⟨"§ 24, stk. 2", "18", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 31, stk. 1", "27", 1⟩, ⟨"§ 32, stk. 2", "2", 2⟩, ⟨"§ 32, stk. 2", "37", 0⟩, ⟨"§ 32, stk. 2", "38", 0⟩, ⟨"§ 32, stk. 3", "26", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260062929
