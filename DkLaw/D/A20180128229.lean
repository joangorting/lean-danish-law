import DkLaw.Basic

namespace DkLaw.D.A20180128229
open DkLaw

def law : Law :=
  ⟨"A20180128229", "/eli/lta/2018/1282", "LBKH",
   "Bekendtgørelse af lov om anerkendelse og fuldbyrdelse af visse udenlandske retsafgørelser m.v. på det civil- og handelsretlige område", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"repealed", 0, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ .leaf))) "8 a" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "8 b" ⟨"active", 3, []⟩ .leaf) "8 c" ⟨"active", 2, []⟩ (.node .leaf "8 d" ⟨"active", 1, []⟩ .leaf)) "8 e" ⟨"active", 1, []⟩ (.node (.node .leaf "8 f" ⟨"active", 1, []⟩ .leaf) "8 g" ⟨"active", 1, []⟩ .leaf)) "8 h" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "8 i" ⟨"active", 7, []⟩ .leaf) "8 j" ⟨"active", 6, []⟩ (.node .leaf "8 k" ⟨"active", 2, []⟩ .leaf)) "8 l" ⟨"active", 2, []⟩ (.node (.node .leaf "9" ⟨"active", 4, []⟩ .leaf) "9 a" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 1", "2", 3⟩, ⟨"§ 8 a, stk. 2", "8 a", 1⟩, ⟨"§ 8 h, stk. 1", "1", 0⟩, ⟨"§ 8 h, stk. 1", "8 h", 2⟩, ⟨"§ 8 h, stk. 2", "1", 0⟩, ⟨"§ 8 h, stk. 3", "1", 0⟩, ⟨"§ 8 i, stk. 2", "8 i", 1⟩, ⟨"§ 8 i, stk. 3", "8 i", 1⟩, ⟨"§ 8 j, stk. 3", "8 j", 1⟩, ⟨"§ 8 j, stk. 3", "8 j", 2⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9 a, stk. 1", "1", 0⟩, ⟨"§ 9 a, stk. 2", "1", 0⟩, ⟨"§ 10", "13", 0⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 15", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20180128229
