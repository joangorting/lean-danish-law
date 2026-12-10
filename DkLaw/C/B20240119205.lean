import DkLaw.Basic
import DkLaw.D.A20230054229
import DkLaw.D.A20240032729
import DkLaw.D.A20260011829

namespace DkLaw.C.B20240119205
open DkLaw

def extRefs_A20230054229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230054229", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20230054229", "22", 2⟩]
def expectedExtFaults_A20230054229_0 : List ParaFault := []
theorem ext_verified_A20230054229_0 : checkExtParaRefsTo DkLaw.D.A20230054229.law extRefs_A20230054229_0 = expectedExtFaults_A20230054229_0 := by decide +kernel

def extRefs_A20240032729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240032729", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20240032729", "17", 2⟩]
def expectedExtFaults_A20240032729_0 : List ParaFault := []
theorem ext_verified_A20240032729_0 : checkExtParaRefsTo DkLaw.D.A20240032729.law extRefs_A20240032729_0 = expectedExtFaults_A20240032729_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 6, stk. 5", "A20260011829", "118 a", 5⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20240119205
