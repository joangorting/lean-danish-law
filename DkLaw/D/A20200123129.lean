import DkLaw.Basic

namespace DkLaw.D.A20200123129
open DkLaw

def law : Law :=
  ⟨"A20200123129", "/eli/lta/2020/1231", "LBKH",
   "Bekendtgørelse af lov om visse civilretlige forhold m.v. ved pensionsopsparing i pengeinstitutter", "Pensionsopsparingsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 4, []⟩ .leaf) "5 a" ⟨"active", 3, []⟩ (.node .leaf "5 b" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 5 a, stk. 2", "5 a", 1⟩, ⟨"§ 5 a, stk. 3", "5 a", 2⟩, ⟨"§ 5 b, stk. 1", "5 a", 0⟩, ⟨"§ 11", "12", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "12", 0⟩, ⟨"§ 13, stk. 3", "15", 0⟩, ⟨"§ 16", "14", 0⟩, ⟨"§ 16", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200123129
