import DkLaw.Basic
import DkLaw.D.A20190008829
import DkLaw.D.A20190008929
import DkLaw.D.A20190009029
import DkLaw.D.A20190009129
import DkLaw.D.A20190009229

namespace DkLaw.C.B20250151905
open DkLaw

def extRefs_A20190008829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190008829", "47", 2⟩, ⟨"Indledning (hjemmel)", "A20190008829", "48", 0⟩]
def expectedExtFaults_A20190008829_0 : List ParaFault := []
theorem ext_verified_A20190008829_0 : checkExtParaRefsTo DkLaw.D.A20190008829.law extRefs_A20190008829_0 = expectedExtFaults_A20190008829_0 := by decide +kernel

def extRefs_A20190008929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190008929", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20190008929", "49", 2⟩, ⟨"Indledning (hjemmel)", "A20190008929", "49", 4⟩, ⟨"Indledning (hjemmel)", "A20190008929", "52", 3⟩]
def expectedExtFaults_A20190008929_0 : List ParaFault := []
theorem ext_verified_A20190008929_0 : checkExtParaRefsTo DkLaw.D.A20190008929.law extRefs_A20190008929_0 = expectedExtFaults_A20190008929_0 := by decide +kernel

def extRefs_A20190009029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190009029", "68", 0⟩, ⟨"Indledning (hjemmel)", "A20190009029", "71", 2⟩]
def expectedExtFaults_A20190009029_0 : List ParaFault := []
theorem ext_verified_A20190009029_0 : checkExtParaRefsTo DkLaw.D.A20190009029.law extRefs_A20190009029_0 = expectedExtFaults_A20190009029_0 := by decide +kernel

def extRefs_A20190009129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190009129", "65", 1⟩, ⟨"Indledning (hjemmel)", "A20190009129", "69", 0⟩]
def expectedExtFaults_A20190009129_0 : List ParaFault := []
theorem ext_verified_A20190009129_0 : checkExtParaRefsTo DkLaw.D.A20190009129.law extRefs_A20190009129_0 = expectedExtFaults_A20190009129_0 := by decide +kernel

def extRefs_A20190009229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190009229", "12", 0⟩]
def expectedExtFaults_A20190009229_0 : List ParaFault := []
theorem ext_verified_A20190009229_0 : checkExtParaRefsTo DkLaw.D.A20190009229.law extRefs_A20190009229_0 = expectedExtFaults_A20190009229_0 := by decide +kernel

end DkLaw.C.B20250151905
