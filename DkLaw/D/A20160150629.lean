import DkLaw.Basic

namespace DkLaw.D.A20160150629
open DkLaw

def law : Law :=
  ⟨"A20160150629", "/eli/lta/2016/1506", "LBKH",
   "Bekendtgørelse af lov om etablering af den selvejende institution Udbetaling Danmark", "Etableringsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "10 a" ⟨"active", 5, []⟩ (.node .leaf "10 b" ⟨"active", 1, []⟩ .leaf)) "11" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "12" ⟨"repealed", 0, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"repealed", 0, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "2" ⟨"repealed", 0, []⟩ .leaf) "3" ⟨"repealed", 0, []⟩ (.node .leaf "4" ⟨"repealed", 0, []⟩ .leaf)) "5" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "6" ⟨"repealed", 0, []⟩ .leaf) "7" ⟨"repealed", 0, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 8, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 9, stk. 7", "9", 1⟩, ⟨"§ 9, stk. 7", "9", 3⟩, ⟨"§ 9, stk. 8", "10", 1⟩, ⟨"§ 9, stk. 8", "10", 2⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "8", 0⟩, ⟨"§ 10, stk. 3", "9", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10 a, stk. 2", "10 a", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160150629
