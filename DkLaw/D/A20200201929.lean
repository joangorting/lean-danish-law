import DkLaw.Basic

namespace DkLaw.D.A20200201929
open DkLaw

def law : Law :=
  ⟨"A20200201929", "/eli/lta/2020/2019", "LBKH",
   "Bekendtgørelse af lov om afgift af lystfartøjsforsikringer (lystfartøjsforsikringsafgiftsloven)", "Lystfartøjsforsikringsafgiftsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "10 a" ⟨"repealed", 0, []⟩ (.node (.node .leaf "11" ⟨"active", 5, []⟩ .leaf) "12" ⟨"repealed", 0, []⟩ .leaf)) "13" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "13 a" ⟨"repealed", 0, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf) "14 a" ⟨"repealed", 0, []⟩ (.node (.node .leaf "14 b" ⟨"repealed", 0, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 8, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 3⟩, ⟨"§ 3, stk. 2", "3", 5⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 4⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 3, stk. 6", "3", 2⟩, ⟨"§ 3, stk. 6", "3", 3⟩, ⟨"§ 3, stk. 6", "3", 4⟩, ⟨"§ 3, stk. 6", "3", 5⟩, ⟨"§ 3, stk. 7", "1", 0⟩, ⟨"§ 3, stk. 7", "3", 8⟩, ⟨"§ 3, stk. 8", "3", 7⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 5", "7", 0⟩, ⟨"§ 7, stk. 1", "3", 8⟩, ⟨"§ 7, stk. 2", "4", 2⟩, ⟨"§ 7, stk. 3", "7", 4⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 10, stk. 1", "3", 8⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 1", "3", 6⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "8", 2⟩, ⟨"§ 11, stk. 1", "16", 2⟩, ⟨"§ 15", "16", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200201929
