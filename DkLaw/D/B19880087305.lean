import DkLaw.Basic

namespace DkLaw.D.B19880087305
open DkLaw

def law : Law :=
  ⟨"B19880087305", "/eli/lta/1988/873", "BEKH",
   "Bekendtgørelse om anvendelsen af De Europæiske Fællesskabers forordning om foranstaltninger med henblik på forbud mod varemærkeforfalskede varers overgang til fri omsætning", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7", "4", 1⟩, ⟨"§ 8", "8", 1⟩, ⟨"§ 8", "8", 2⟩, ⟨"§ 8", "8", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8", "§ 8, stk. 2", "stk_out_of_range"⟩, ⟨"§ 8", "§ 8, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19880087305
