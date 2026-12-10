import DkLaw.Basic
import DkLaw.D.A20240025429
import DkLaw.D.A20240028029
import DkLaw.D.A20260095329
import DkLaw.D.B20230121605

namespace DkLaw.C.B20250022005
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 7", "A20240025429", "26", 1⟩, ⟨"§ 12", "A20240025429", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20240025429", "25", 0⟩, ⟨"Indledning (hjemmel)", "A20240025429", "26", 2⟩, ⟨"Indledning (hjemmel)", "A20240025429", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20240025429", "31", 2⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 5", "A20240028029", "49", 0⟩, ⟨"§ 5", "A20240028029", "97 a", 2⟩, ⟨"§ 12", "A20240028029", "163", 0⟩, ⟨"§ 12", "A20240028029", "97", 2⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 12", "A20260095329", "9 a", 8⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_B20230121605_0 : List ExtParaRef := [⟨"§ 12", "B20230121605", "80", 3⟩, ⟨"§ 13", "B20230121605", "80", 2⟩]
def expectedExtFaults_B20230121605_0 : List ParaFault := []
theorem ext_verified_B20230121605_0 : checkExtParaRefsTo DkLaw.D.B20230121605.law extRefs_B20230121605_0 = expectedExtFaults_B20230121605_0 := by decide +kernel

end DkLaw.C.B20250022005
