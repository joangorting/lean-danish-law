import DkLaw.Basic
import DkLaw.D.A20190008829
import DkLaw.D.A20190008929
import DkLaw.D.A20190009029
import DkLaw.D.A20190009129

namespace DkLaw.C.B20160157805
open DkLaw

def extRefs_A20190008829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190008829", "45 b", 4⟩]
def expectedExtFaults_A20190008829_0 : List ParaFault := []
theorem ext_verified_A20190008829_0 : checkExtParaRefsTo DkLaw.D.A20190008829.law extRefs_A20190008829_0 = expectedExtFaults_A20190008829_0 := by decide +kernel

def extRefs_A20190008929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190008929", "41 b", 4⟩]
def expectedExtFaults_A20190008929_0 : List ParaFault := []
theorem ext_verified_A20190008929_0 : checkExtParaRefsTo DkLaw.D.A20190008929.law extRefs_A20190008929_0 = expectedExtFaults_A20190008929_0 := by decide +kernel

def extRefs_A20190009029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190009029", "65 b", 4⟩]
def expectedExtFaults_A20190009029_0 : List ParaFault := []
theorem ext_verified_A20190009029_0 : checkExtParaRefsTo DkLaw.D.A20190009029.law extRefs_A20190009029_0 = expectedExtFaults_A20190009029_0 := by decide +kernel

def extRefs_A20190009129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190009129", "61 b", 4⟩]
def expectedExtFaults_A20190009129_0 : List ParaFault := []
theorem ext_verified_A20190009129_0 : checkExtParaRefsTo DkLaw.D.A20190009129.law extRefs_A20190009129_0 = expectedExtFaults_A20190009129_0 := by decide +kernel

end DkLaw.C.B20160157805
