import DkLaw.Basic

namespace DkLaw.D.A20110008029
open DkLaw

def law : Law :=
  ⟨"A20110008029", "/eli/lta/2011/80", "LBKH",
   "Bekendtgørelse af lov for Færøerne om oplysninger, der skal medsendes om betaler ved pengeoverførsler", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "9", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 12", "17", 0⟩, ⟨"§ 17, stk. 6", "17", 3⟩, ⟨"§ 17, stk. 6", "17", 4⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 1", "9", 1⟩, ⟨"§ 20, stk. 1", "9", 2⟩, ⟨"§ 20, stk. 1", "9", 4⟩, ⟨"§ 20, stk. 1", "9", 6⟩, ⟨"§ 20, stk. 1", "10", 3⟩, ⟨"§ 20, stk. 1", "11", 1⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 1", "13", 0⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 1", "17", 4⟩, ⟨"§ 20, stk. 1", "17", 5⟩, ⟨"§ 20, stk. 1", "17", 6⟩, ⟨"§ 20, stk. 2", "18", 2⟩, ⟨"§ 21, stk. 2", "2", 2⟩, ⟨"§ 21, stk. 2", "3", 2⟩, ⟨"§ 21, stk. 2", "4", 0⟩, ⟨"§ 21, stk. 2", "10", 2⟩, ⟨"§ 21, stk. 2", "11", 3⟩, ⟨"§ 21, stk. 2", "12", 0⟩, ⟨"§ 21, stk. 2", "17", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20110008029
