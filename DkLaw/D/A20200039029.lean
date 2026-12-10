import DkLaw.Basic

namespace DkLaw.D.A20200039029
open DkLaw

def law : Law :=
  ⟨"A20200039029", "/eli/lta/2020/390", "LBKH",
   "Bekendtgørelse af lov om Dansk Internationalt Skibsregister", "DIS-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "11 a" ⟨"active", 3, []⟩ .leaf) "11 b" ⟨"active", 2, []⟩ .leaf)) "11 c" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "11 d" ⟨"active", 3, []⟩ .leaf) "11 e" ⟨"active", 1, []⟩ .leaf) "11 f" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf))) "14" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ .leaf) "8 a" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "10", 2⟩, ⟨"§ 3, stk. 2", "10", 3⟩, ⟨"§ 3, stk. 3", "8 a", 0⟩, ⟨"§ 8 a", "15 a", 0⟩, ⟨"§ 8 a", "15 b", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 2", "4", 0⟩, ⟨"§ 11, stk. 3", "1", 2⟩, ⟨"§ 11 a, stk. 1", "1", 0⟩, ⟨"§ 11 a, stk. 1", "2", 0⟩, ⟨"§ 11 a, stk. 2", "11 a", 1⟩, ⟨"§ 11 b, stk. 1", "11 a", 0⟩, ⟨"§ 11 c, stk. 1", "1", 0⟩, ⟨"§ 11 c, stk. 1", "2", 0⟩, ⟨"§ 11 c, stk. 3", "11 c", 1⟩, ⟨"§ 11 c, stk. 3", "11 c", 5⟩, ⟨"§ 11 c, stk. 4", "11 c", 1⟩, ⟨"§ 11 d, stk. 1", "11 c", 0⟩, ⟨"§ 11 d, stk. 2", "11 c", 0⟩, ⟨"§ 11 e", "3", 0⟩, ⟨"§ 11 e", "4", 0⟩, ⟨"§ 11 e", "7", 0⟩, ⟨"§ 11 e", "10", 0⟩, ⟨"§ 12", "1", 2⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 1", "11 b", 2⟩, ⟨"§ 13, stk. 1", "11 d", 1⟩, ⟨"§ 13, stk. 1", "11 d", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8 a", "§ 15 a", "missing_para"⟩, ⟨"§ 8 a", "§ 15 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200039029
