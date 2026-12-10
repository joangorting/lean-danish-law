import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260046429
import DkLaw.D.A20260046729

namespace DkLaw.C.B20240142205
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "61", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "61", 9⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 1", "A20260046429", "51", 1⟩, ⟨"Indledning (hjemmel)", "A20260046429", "51", 5⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

def extRefs_A20260046729_0 : List ExtParaRef := [⟨"§ 1", "A20260046729", "59", 1⟩]
def expectedExtFaults_A20260046729_0 : List ParaFault := []
theorem ext_verified_A20260046729_0 : checkExtParaRefsTo DkLaw.D.A20260046729.law extRefs_A20260046729_0 = expectedExtFaults_A20260046729_0 := by decide +kernel

end DkLaw.C.B20240142205
