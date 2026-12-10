import DkLaw.Basic

namespace DkLaw.D.B20100109105
open DkLaw

def law : Law :=
  ⟨"B20100109105", "/eli/lta/2010/1091", "BEKH",
   "Bekendtgørelse for Færøerne om hedgeforeningers opgørelse af risici", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 6, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9, stk. 2", "2", 0⟩, ⟨"§ 9, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 2", "6", 0⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 14, stk. 2", "12", 2⟩, ⟨"§ 14, stk. 5", "13", 0⟩, ⟨"§ 15, stk. 1", "2", 1⟩, ⟨"§ 15, stk. 1", "5", 1⟩, ⟨"§ 15, stk. 1", "5", 2⟩, ⟨"§ 15, stk. 1", "6", 1⟩, ⟨"§ 15, stk. 1", "7", 1⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 1", "12", 2⟩, ⟨"§ 15, stk. 1", "12", 5⟩, ⟨"§ 15, stk. 1", "13", 2⟩, ⟨"§ 15, stk. 1", "13", 3⟩, ⟨"§ 15, stk. 1", "14", 2⟩, ⟨"§ 15, stk. 1", "14", 3⟩, ⟨"§ 15, stk. 1", "14", 4⟩, ⟨"§ 15, stk. 1", "14", 5⟩, ⟨"§ 15, stk. 1", "14", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100109105
