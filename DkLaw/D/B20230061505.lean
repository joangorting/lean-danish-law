import DkLaw.Basic

namespace DkLaw.D.B20230061505
open DkLaw

def law : Law :=
  ⟨"B20230061505", "/eli/lta/2023/615", "BEKH",
   "Bekendtgørelse om Dansk e-Infrastruktur Konsortiums opgaver og organisering m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 1", "10", 1⟩, ⟨"§ 8", "10", 1⟩, ⟨"§ 9, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 2", "5", 0⟩, ⟨"§ 10, stk. 3", "2", 1⟩, ⟨"§ 10, stk. 3", "2", 2⟩, ⟨"§ 10, stk. 3", "2", 3⟩, ⟨"§ 10, stk. 3", "2", 4⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 12", "17", 0⟩, ⟨"§ 13", "15", 0⟩, ⟨"§ 13", "16", 0⟩, ⟨"§ 16, stk. 2", "13", 0⟩, ⟨"§ 16, stk. 2", "15", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230061505
