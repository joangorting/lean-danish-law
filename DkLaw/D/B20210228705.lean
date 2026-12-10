import DkLaw.Basic

namespace DkLaw.D.B20210228705
open DkLaw

def law : Law :=
  ⟨"B20210228705", "/eli/lta/2021/2287", "BEKH",
   "Bekendtgørelse om tilladelse til fiskeri efter muslinger, østers samt kombinationer heraf, herunder om overdragelige fartøjstilladelsesandele", "FTA bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 10, []⟩ .leaf)) "13" ⟨"active", 8, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 8, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 3", "14", 0⟩, ⟨"§ 10, stk. 2", "13", 1⟩, ⟨"§ 10, stk. 3", "13", 1⟩, ⟨"§ 10, stk. 3", "13", 5⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 11", "4", 0⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 6", "12", 1⟩, ⟨"§ 12, stk. 6", "12", 2⟩, ⟨"§ 12, stk. 7", "12", 1⟩, ⟨"§ 12, stk. 7", "12", 2⟩, ⟨"§ 12, stk. 8", "12", 6⟩, ⟨"§ 12, stk. 8", "12", 7⟩, ⟨"§ 12, stk. 9", "12", 4⟩, ⟨"§ 12, stk. 9", "12", 5⟩, ⟨"§ 12, stk. 10", "12", 3⟩, ⟨"§ 12, stk. 10", "12", 8⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 5", "13", 1⟩, ⟨"§ 13, stk. 6", "13", 1⟩, ⟨"§ 13, stk. 7", "13", 1⟩, ⟨"§ 14, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 1", "10", 2⟩, ⟨"§ 16, stk. 1", "10", 3⟩, ⟨"§ 16, stk. 1", "12", 1⟩, ⟨"§ 16, stk. 1", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210228705
