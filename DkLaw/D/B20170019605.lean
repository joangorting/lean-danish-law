import DkLaw.Basic

namespace DkLaw.D.B20170019605
open DkLaw

def law : Law :=
  ⟨"B20170019605", "/eli/lta/2017/196", "BEKH",
   "Bekendtgørelse for Færøerne om certifikater til bekræftelse af forsikring eller anden garanti til dækning af det civilretlige ansvar for forureningsskader forårsaget af bunkersolie fra skibe", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "175", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "1", 3⟩, ⟨"§ 4, stk. 1", "1", 4⟩, ⟨"§ 4, stk. 1", "1", 5⟩, ⟨"§ 4, stk. 1", "1", 6⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "1", 2⟩, ⟨"§ 5", "1", 3⟩, ⟨"§ 5", "1", 4⟩, ⟨"§ 5", "1", 5⟩, ⟨"§ 5", "1", 6⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 13, stk. 1", "10", 2⟩, ⟨"§ 13, stk. 1", "10", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 175", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170019605
