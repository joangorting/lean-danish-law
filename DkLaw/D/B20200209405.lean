import DkLaw.Basic

namespace DkLaw.D.B20200209405
open DkLaw

def law : Law :=
  ⟨"B20200209405", "/eli/lta/2020/2094", "BEKH",
   "Bekendtgørelse for Færøerne om politiets sikring af den offentlige orden og beskyttelse af enkeltpersoners og den offentlige sikkerhed mv., samt politiets adgang til at iværksætte midlertidige foranst", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 7, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 6, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 2", "3", 2⟩, ⟨"§ 6, stk. 2", "3", 3⟩, ⟨"§ 6, stk. 2", "3", 5⟩, ⟨"§ 6, stk. 3", "3", 4⟩, ⟨"§ 6, stk. 6", "6", 2⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 6, stk. 7", "6", 5⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "2", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 1", "14", 2⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 1", "14", 1⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 1", "3", 5⟩, ⟨"§ 17, stk. 1", "4", 2⟩, ⟨"§ 17, stk. 1", "6", 1⟩, ⟨"§ 17, stk. 1", "6", 2⟩, ⟨"§ 17, stk. 1", "8", 1⟩, ⟨"§ 17, stk. 1", "12", 4⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 1", "3", 1⟩, ⟨"§ 17, stk. 1", "4", 1⟩, ⟨"§ 17, stk. 2", "6", 3⟩, ⟨"§ 17, stk. 2", "6", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200209405
