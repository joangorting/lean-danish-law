import DkLaw.Basic
import DkLaw.D.A19830015030
import DkLaw.D.A20260040229
import DkLaw.D.A20260079329
import DkLaw.D.A20260095329

namespace DkLaw.C.B20260122505
open DkLaw

def extRefs_A19830015030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A19830015030", "14", 0⟩]
def expectedExtFaults_A19830015030_0 : List ParaFault := []
theorem ext_verified_A19830015030_0 : checkExtParaRefsTo DkLaw.D.A19830015030.law extRefs_A19830015030_0 = expectedExtFaults_A19830015030_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260040229", "7", 2⟩, ⟨"§ 11, stk. 1", "A20260040229", "7", 2⟩, ⟨"§ 13", "A20260040229", "7", 2⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 14, stk. 5", "A20260079329", "6", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 4, stk. 9", "A20260095329", "8", 0⟩, ⟨"§ 4, stk. 9", "A20260095329", "7", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20260122505
