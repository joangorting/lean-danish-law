import DkLaw.Basic
import DkLaw.D.A20170012629
import DkLaw.D.A20230040730
import DkLaw.D.A20260075930

namespace DkLaw.C.B20260096005
open DkLaw

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170012629", "35 a", 0⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20170012629 § 35 a", "missing_para"⟩]
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230040730", "20", 0⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_A20260075930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260075930", "51", 0⟩]
def expectedExtFaults_A20260075930_0 : List ParaFault := []
theorem ext_verified_A20260075930_0 : checkExtParaRefsTo DkLaw.D.A20260075930.law extRefs_A20260075930_0 = expectedExtFaults_A20260075930_0 := by decide +kernel

end DkLaw.C.B20260096005
