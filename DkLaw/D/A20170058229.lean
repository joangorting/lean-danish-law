import DkLaw.Basic

namespace DkLaw.D.A20170058229
open DkLaw

def law : Law :=
  ⟨"A20170058229", "/eli/lta/2017/582", "LBKH",
   "Bekendtgørelse af lov om forsvarets formål, opgaver og organisation m.v.", "Forsvarsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"repealed", 0, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf)) "7 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "8 a" ⟨"active", 1, []⟩ .leaf) "8 b" ⟨"active", 4, []⟩ (.node (.node .leaf "8 c" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8", "3", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8 a", "8 b", 1⟩, ⟨"§ 8 a", "8 b", 2⟩, ⟨"§ 8 a", "8 b", 3⟩, ⟨"§ 8 a", "8 b", 4⟩, ⟨"§ 8 a", "8 c", 0⟩, ⟨"§ 8 c, stk. 3", "8 c", 2⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 3", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170058229
